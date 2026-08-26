import {
  AlignmentType,
  BorderStyle,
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
import { OBJETIVOS_HOLISTICOS, ENCABEZADOS_NIVEL } from '../constants/sep.js'
import {
  areasDePDC,
  DIMENSIONES,
  FORMATOS,
  PONDERACION_2026,
  PUNTOS_TOTALES,
  ESCALA_AUTOEVAL,
  indicadoresAutoevaluacion,
  planDiagnostico,
} from './evaluacion.js'
import { actividadesDePDC } from './actividadesEvaluativas.js'
import { lineasConVineta } from './pdcFormato.js'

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

const AZUL = '003DA5'
const AZUL_CLARO = 'D6E4FF'
const GRIS_CLARO = 'F2F2F2'
const GRIS_BORDE = 'CCCCCC'
const ANCHO_TABLA = 10466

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

const run = (text, { bold, italics, color, size } = {}) =>
  new TextRun({ text, font: 'Arial', size: size ?? 18, bold, italics, color })

const parrafo = (texto, { bold, italics, color, size, align } = {}) =>
  new Paragraph({
    alignment: align,
    children: [run(texto, { bold, italics, color, size })],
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
    width: width ? { size: width, type: WidthType.DXA } : undefined,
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
        children: [run(texto, { bold: true, color: 'FFFFFF', size: 17 })],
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
      width: { size: ANCHO_TABLA, type: WidthType.DXA },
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

/** Los contenidos del modulo, numerados como «Unidad tematica N° 1…». */
function unidadesTematicas(area) {
  const lineas = (area.semanas ?? [])
    .flatMap((x) => String(x?.contenido || '').split(SALTO))
    .map((t) => t.trim())
    .filter(Boolean)
  // Si el catalogo ya trae las unidades del modulo (van en `descripcion`, sacadas
  // de la Guia de Trabajo), se usan tal cual: ya vienen numeradas y con su
  // enunciado oficial. Numerarlas otra vez daria «Unidad tematica N° 1. Unidad
  // tematica N° 1…». Si no las trae, se numeran los modulos elegidos, que es lo
  // unico que hay.
  const yaSonUnidades = lineas.filter((t) => /^Unidad tem[áa]tica/i.test(t))
  if (yaSonUnidades.length) return yaSonUnidades.join(SALTO)
  return lineas.map((t, i) => 'Unidad temática N° ' + (i + 1) + '. ' + t).join(SALTO)
}

/**
 * PLANIFICACION MODULAR: el modulo completo del semestre.
 * Contenidos · Temas generadores · Actividades articuladas al POA · Producto · Tiempo
 */
function documentoModularSemestre(d, areas) {
  const area = areas[0] ?? {}
  const cols = [2400, 2000, 2200, 2400, 1466]
  const fila = new TableRow({
    children: [
      celda({
        children: parrafosMulti(unidadesTematicas(area), { vinetas: true }),
        width: cols[0],
      }),
      celda({ children: parrafosMulti(d.temaGenerador || '', { vinetas: true }), width: cols[1] }),
      celda({ children: parrafosMulti(d.actividadesPSP || '', { vinetas: true }), width: cols[2] }),
      celda({ children: parrafosMulti(d.productoModulo || '', { vinetas: true }), width: cols[3] }),
      celda({
        children: [parrafo(d.tiempoModulo || '', { align: AlignmentType.CENTER })],
        width: cols[4],
        vAlign: VerticalAlign.CENTER,
      }),
    ],
  })
  return [
    ...encabezadoCEA(d, area, 'PLANIFICACIÓN MODULAR'),
    new Table({
      width: { size: ANCHO_TABLA, type: WidthType.DXA },
      borders: BORDES_TABLA,
      rows: [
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
        fila,
      ],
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
  const sem = area.semanas ?? []
  const c = area.criterios ?? {}
  const dim = (etiqueta, items) =>
    (items ?? []).length ? etiqueta + ': ' + (items ?? []).join(' ') : ''
  const momentos = [
    ['Práctica', 'Exploración de conocimientos previos', dim('SER', c.ser)],
    ['Teoría', 'Aprendizaje basado en problemas', dim('SABER', c.saber)],
    ['Valoración', 'Aprendizaje basado en el pensamiento', dim('HACER', c.hacer)],
    ['Producción', 'Trabajo comunitario productivo', dim('DECIDIR', c.decidir)],
  ]
  // Los cuatro momentos son del MISMO modulo, no de semanas distintas: antes se
  // tomaba «el momento i de la semana i» y con un solo modulo elegido solo se
  // llenaba la primera fila.
  //
  // Y el orden NO coincide: el catalogo los guarda Practica · Teoria ·
  // PRODUCCION · Valoracion (MOMENTOS_SECUENCIA), mientras que el documento del
  // centro va Practica · Teoria · VALORACION · Produccion. Sin este mapeo, la
  // fila de Valoracion mostraba el texto de Produccion.
  const delModulo = String(sem[0]?.momentos || '').split(SALTO_DOBLE)
  const ORDEN_DOC = [0, 1, 3, 2]
  const textoMomento = (i) => delModulo[ORDEN_DOC[i]] || ''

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
  momentos.forEach((m, i) => {
    const celdas = []
    if (i === 0) {
      celdas.push(
        celda({
          children: parrafosMulti(unidadesTematicas(area), { vinetas: true }),
          width: cols[0],
          rowSpan: 4,
        }),
      )
    }
    celdas.push(
      celda({ children: [parrafo(m[0], { bold: true })], width: cols[1] }),
      celda({ children: [parrafo(m[1])], width: cols[2] }),
      celda({ children: parrafosMulti(textoMomento(i)), width: cols[3] }),
    )
    if (i === 0) {
      celdas.push(
        celda({
          children: parrafosMulti(sem[0]?.recursos || '', { vinetas: true }),
          width: cols[4],
          rowSpan: 4,
        }),
      )
    }
    celdas.push(celda({ children: parrafosMulti(m[2]), width: cols[5] }))
    filas.push(new TableRow({ children: celdas }))
  })

  return [
    ...encabezadoCEA(d, area, 'PLANIFICACIÓN AULA/TALLER', [['Duración:', d.tiempoModulo]]),
    new Table({
      width: { size: ANCHO_TABLA, type: WidthType.DXA },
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
    parrafo('EDUCACIÓN TÉCNICA TECNOLÓGICA PRODUCTIVA', {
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
      width: { size: ANCHO_TABLA, type: WidthType.DXA },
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
    ['Carrera', d.area || ''],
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
    width: { size: ANCHO_TABLA, type: WidthType.DXA },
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
    width: { size: ANCHO_TABLA, type: WidthType.DXA },
    columnWidths: [2000, 3233, 2000, 3233],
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
  ].join('\n\n')
}

/**
 * Tabla de la PLANIFICACION MODULAR de los Centros de Educacion Alternativa.
 *
 * No es una variante del PDC: es otro documento (RM 0001/2026 Alternativa,
 * art. 28.I.a.2). La unidad tematica encabeza la fila, la metodologia reune los
 * cuatro momentos y la evaluacion va por dimensiones —con DECIDIR, que en
 * Educacion Regular no lleva criterio (Art. 31.4) pero en EPJA tiene 10 puntos
 * propios (RM 0183/2024, art. 13)—.
 *
 * Se dibuja aparte y no reusando `tablaPrincipal` porque casi nada coincide:
 * distintas columnas, distinto reparto por fila y distinto contenido.
 */
const SALTO = String.fromCharCode(10)
const SALTO_DOBLE = SALTO + SALTO

function tablaModulosCEA(d) {
  const cols = [1800, 2000, 2600, 1700, 900, 1466]
  const sem = d.semanas ?? []
  const crit = d.criterios ?? {}
  const dimension = (etiqueta, items) =>
    (items ?? []).length ? `${etiqueta}: ${(items ?? []).join(' ')}` : ''
  // Las cuatro filas son los cuatro momentos, cada uno con su dimension al lado,
  // que es como esta armado el documento que usan los facilitadores.
  const filasMomento = [
    ['Práctica', dimension('SER', crit.ser)],
    ['Teoría', dimension('SABER', crit.saber)],
    ['Valoración', dimension('HACER', crit.hacer)],
    ['Producción', dimension('DECIDIR', crit.decidir)],
  ]
  const momentosDe = (i) => String(sem[i]?.momentos || '').split(SALTO_DOBLE)
  const contenidoDe = () =>
    sem
      .map((s) => String(s?.contenido || '').trim())
      .filter(Boolean)
      .map((t, i) => `${i + 1}. ${t}`)
      .join(SALTO)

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

  filasMomento.forEach(([momento, evaluacion], i) => {
    const celdas = []
    if (i === 0) {
      celdas.push(
        celda({
          children: parrafosMulti(d.unidadTematica || d.area || '', { bold: true }),
          width: cols[0],
          rowSpan: 4,
        }),
        celda({
          children: parrafosMulti(contenidoDe(), { vinetas: true }),
          width: cols[1],
          rowSpan: 4,
        }),
      )
    }
    const texto = momentosDe(i)[i] || momentosDe(0)[i] || ''
    celdas.push(
      celda({ children: parrafosMulti(texto ? `${momento}: ${texto}` : '', {}), width: cols[2] }),
    )
    if (i === 0) {
      celdas.push(
        celda({
          children: parrafosMulti(sem[0]?.recursos || '', { vinetas: true }),
          width: cols[3],
          rowSpan: 4,
        }),
        celda({
          children: parrafosMulti(
            [d.fecha_inicio, d.fecha_fin].filter(Boolean).join(' al ') || '',
            { align: AlignmentType.CENTER },
          ),
          width: cols[4],
          rowSpan: 4,
        }),
      )
    }
    celdas.push(celda({ children: parrafosMulti(evaluacion, {}), width: cols[5] }))
    filas.push(new TableRow({ children: celdas }))
  })

  return new Table({
    width: { size: ANCHO_TABLA, type: WidthType.DXA },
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
  const anchos = conPerfiles
    ? // El perfil oficial son ~900 caracteres de viñetas: necesita ancho real.
      // Se lo quitamos a Momentos y Recursos, que en formato B ceden espacio.
      [1200, 1500, 2500, 1300, 2100, 1866]
    : [1400, 1600, 3100, 1700, 600, 2066]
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
    width: { size: ANCHO_TABLA, type: WidthType.DXA },
    columnWidths: anchos,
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
    width: { size: ANCHO_TABLA, type: WidthType.DXA },
    columnWidths: anchos,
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
                color: 'FFFFFF',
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

  // Fila vacía (cuando no se llenó nada): se conserva el formato anterior.
  const filaEstudianteVacia = (n) =>
    new TableRow({
      children: [
        celda({ children: [parrafo(''), parrafo('')], width: anchos[0] }),
        celda({ children: [parrafo(`Estudiante ${n}:`), parrafo('')], width: anchos[1] }),
        celda({ children: [parrafo(''), parrafo('')], width: anchos[2] }),
        celda({ children: [parrafo(''), parrafo('')], width: anchos[3] }),
      ],
    })

  // Fila con los datos cargados desde la app.
  const filaEstudianteLlena = (e, n) => {
    const tipo = e.tipo === 'Otro' ? e.tipoOtro || 'Otro' : e.tipo || ''
    return new TableRow({
      children: [
        celda({ children: parrafosMulti(e.contenido || ''), width: anchos[0] }),
        celda({
          children: [parrafo(`Estudiante ${n}:`, { bold: true }), ...parrafosMulti(tipo)],
          width: anchos[1],
        }),
        celda({ children: parrafosMulti(e.adaptacion || ''), width: anchos[2] }),
        celda({ children: parrafosMulti(e.criterio || ''), width: anchos[3] }),
      ],
    })
  }

  const lista = Array.isArray(significativas)
    ? significativas.filter((e) => e && (e.contenido || e.tipo || e.adaptacion || e.criterio))
    : []

  const filasEstudiantes =
    lista.length > 0
      ? lista.map((e, i) => filaEstudianteLlena(e, i + 1))
      : [filaEstudianteVacia(1), filaEstudianteVacia(2)]

  return new Table({
    width: { size: ANCHO_TABLA, type: WidthType.DXA },
    columnWidths: anchos,
    borders: BORDES_TABLA,
    rows: [filaTitulo, filaEncabezado, ...filasEstudiantes],
  })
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
  return `PDC_${limpiar(d.area)}_${limpiar(d.grado)}_${limpiar(d.nivel)}_T${d.trimestre}_N${d.num_pdc}.docx`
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
  if (d.formato === 'modulos') return documentoModularCEA(d, areasParaTabla)
  if (d.formato === 'modular_semestre') return documentoModularSemestre(d, areasParaTabla)
  if (d.formato === 'aula_taller') return documentoAulaTaller(d, areasParaTabla)

  const hijos = [
    parrafo(ENCABEZADOS_NIVEL[d.nivel] || '', {
      bold: true,
      size: 24,
      align: AlignmentType.CENTER,
    }),
    parrafo(`PLAN DE DESARROLLO CURRICULAR Nº ${d.num_pdc || 1}`, {
      bold: true,
      size: 22,
      align: AlignmentType.CENTER,
    }),
    parrafo(''),
    parrafo('1. Datos referenciales', { bold: true, size: 20 }),
    tablaDatosReferenciales(d),
    parrafo(''),
    parrafo('2. Desarrollo', { bold: true, size: 20 }),
  ]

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
    // Objetivo holístico POR ÁREA, pero sin repetir: si todas las áreas comparten
    // el mismo (caso típico: caen al de nivel), se imprime UNA sola vez arriba; si
    // alguna difiere, se imprime dentro de cada área.
    const holisticoDeArea = (a) => a.objetivoHolistico?.trim() || objetivoHolistico
    const distintos = [...new Set(areasParaTabla.map(holisticoDeArea).filter(Boolean))]
    const holisticoUnico = distintos.length <= 1
    if (holisticoUnico) {
      hijos.push(
        parrafo('Objetivo holístico', { bold: true }),
        parrafo(distintos[0] || objetivoHolistico, { size: 18 }),
        parrafo(''),
      )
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
      if (!holisticoUnico) {
        hijos.push(
          parrafo('Objetivo holístico', { bold: true }),
          parrafo(holisticoDeArea(a), { size: 18 }),
          parrafo(''),
        )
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

  hijos.push(tablaAdaptaciones(d.adaptaciones?.significativas))

  const doc = new Document({
    styles: {
      default: {
        document: { run: { font: 'Arial', size: 18 } },
      },
    },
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
  return { blob, nombre: nombreArchivo(d) }
}

/** Dispara la descarga de un blob como archivo (reutilizable). */
export function descargarBlob(blob, nombre) {
  const url = URL.createObjectURL(blob)
  const a = document.createElement('a')
  a.href = url
  a.download = nombre
  document.body.appendChild(a)
  a.click()
  document.body.removeChild(a)
  URL.revokeObjectURL(url)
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
  const url = URL.createObjectURL(blob)
  const a = document.createElement('a')
  a.href = url
  a.download = nombre
  document.body.appendChild(a)
  a.click()
  document.body.removeChild(a)
  URL.revokeObjectURL(url)
}

/** Banda de ponderación oficial 2026 (Ser 10 · Saber 45 · Hacer 40 · Autoeval 5 = 100). */
function tablaPonderacion() {
  const cols = [...PONDERACION_2026, { etiqueta: 'Total', puntos: PUNTOS_TOTALES }]
  const ancho = Math.floor(ANCHO_TABLA / cols.length)
  return new Table({
    width: { size: ANCHO_TABLA, type: WidthType.DXA },
    columnWidths: cols.map(() => ancho),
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
    width: { size: ANCHO_TABLA, type: WidthType.DXA },
    columnWidths: anchos,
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
  const d = datos
  const areas = areasDePDC(d)
  const cfg = FORMATOS[formato] ?? FORMATOS.rubrica

  // En Inicial la evaluación es CUALITATIVA (RM 0190/2024): sin ponderación numérica.
  const esInicial = d.nivel === 'Inicial'
  const hijos = [
    parrafo(ENCABEZADOS_NIVEL[d.nivel] || '', {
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
          parrafo('Ponderación oficial 2026 (RM N° 0001/2026)', { bold: true, size: 18 }),
          tablaPonderacion(),
          parrafo('La autoevaluación (Ser y Decidir) se valora en su propio instrumento.', {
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

  const nombre = `Evaluacion_${limpiarNombre(cfg.etiqueta)}_${limpiarNombre(d.area || areas[0]?.area)}_${limpiarNombre(d.grado)}_T${d.trimestre || ''}.docx`
  await descargarDocx(documentoA4(hijos), nombre)
}

// ─────────────────────────────────────────────────────────────────────────────
// AUTOEVALUACIÓN del estudiante (Ser + Decidir, 5 pts) — Reglamento Art. 29
// ─────────────────────────────────────────────────────────────────────────────

function tablaAutoevaluacion() {
  const anchoDim = 1400
  const anchoInd = 5400
  const anchoEscala = Math.floor((ANCHO_TABLA - anchoDim - anchoInd) / ESCALA_AUTOEVAL.length)
  const anchos = [anchoDim, anchoInd, ...ESCALA_AUTOEVAL.map(() => anchoEscala)]
  const filas = [
    new TableRow({
      tableHeader: true,
      children: [
        celdaEncabezado('Dimensión', anchos[0]),
        celdaEncabezado('Me evalúo: ¿cómo lo hago?', anchos[1]),
        ...ESCALA_AUTOEVAL.map((e, i) => celdaEncabezado(e, anchos[2 + i])),
      ],
    }),
  ]
  const filasPorDim = indicadoresAutoevaluacion()
  ;['Ser', 'Decidir'].forEach((dim) => {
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
    width: { size: ANCHO_TABLA, type: WidthType.DXA },
    columnWidths: anchos,
    borders: BORDES_TABLA,
    rows: filas,
  })
}

/** Genera y descarga la ficha de autoevaluación del estudiante (.docx). */
export async function generarYDescargarAutoevaluacion(datos) {
  const d = datos
  const hijos = [
    parrafo(ENCABEZADOS_NIVEL[d.nivel] || '', {
      bold: true,
      size: 24,
      align: AlignmentType.CENTER,
    }),
    parrafo('AUTOEVALUACIÓN DEL ESTUDIANTE', { bold: true, size: 22, align: AlignmentType.CENTER }),
    parrafo(
      d.nivel === 'Inicial'
        ? 'Dimensiones Ser y Decidir · autoevaluación cualitativa (sin puntaje)'
        : 'Dimensiones Ser y Decidir · vale 5 puntos · paralela al trimestre',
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
    tablaAutoevaluacion(),
    parrafo(''),
    parrafo(`Escala: ${ESCALA_AUTOEVAL.join(' · ')}.`, { italics: true, size: 16 }),
  ]
  const nombre = `Autoevaluacion_${limpiarNombre(d.grado)}_T${d.trimestre || ''}.docx`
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
    width: { size: ANCHO_TABLA, type: WidthType.DXA },
    columnWidths: anchos,
    borders: BORDES_TABLA,
    rows,
  })
}

/** Genera y descarga el plan de evaluación diagnóstica de inicio (.docx). */
export async function generarYDescargarDiagnostico(datos) {
  const d = datos
  const plan = planDiagnostico(d)
  const cualitativa = d.nivel === 'Inicial'
  const hijos = [
    parrafo(ENCABEZADOS_NIVEL[d.nivel] || '', {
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
  const nombre = `Diagnostico_${limpiarNombre(d.area || plan.filas[0]?.area)}_${limpiarNombre(d.grado)}.docx`
  await descargarDocx(documentoA4(hijos), nombre)
}

// ─────────────────────────────────────────────────────────────────────────────
// ACTIVIDADES EVALUATIVAS por tema (10–15): guía del maestro y cuadernillo
// imprimible del estudiante. Ver src/lib/actividadesEvaluativas.js.
// ─────────────────────────────────────────────────────────────────────────────

function tablaActividades(items) {
  const anchoN = 700
  const anchoDim = 1500
  const anchoTipo = 2200
  const anchoEnun = ANCHO_TABLA - anchoN - anchoDim - anchoTipo
  const anchos = [anchoN, anchoDim, anchoTipo, anchoEnun]
  const rows = [
    new TableRow({
      tableHeader: true,
      children: [
        celdaEncabezado('N°', anchos[0]),
        celdaEncabezado('Dimensión', anchos[1]),
        celdaEncabezado('Tipo', anchos[2]),
        celdaEncabezado('Actividad evaluativa', anchos[3]),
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
            celda({ children: [parrafo(it.dimension, { bold: true })], width: anchos[1] }),
            celda({ children: [parrafo(it.tipo)], width: anchos[2] }),
            celda({ children: parrafosMulti(it.enunciado), width: anchos[3] }),
          ],
        }),
    ),
  ]
  return new Table({
    width: { size: ANCHO_TABLA, type: WidthType.DXA },
    columnWidths: anchos,
    borders: BORDES_TABLA,
    rows,
  })
}

const LINEA_RESPUESTA = '_'.repeat(90) // renglón para responder en el cuadernillo

/**
 * Genera y descarga las actividades evaluativas del PDC (.docx).
 * `variante`: 'maestro' (tabla con dimensión y tipo) | 'estudiante'
 * (cuadernillo imprimible, numerado y con renglones para responder).
 */
export async function generarYDescargarActividades(datos, { variante = 'maestro' } = {}) {
  const d = datos
  const porArea = actividadesDePDC(d)
  const esCuadernillo = variante === 'estudiante'

  const hijos = [
    parrafo(ENCABEZADOS_NIVEL[d.nivel] || '', {
      bold: true,
      size: 24,
      align: AlignmentType.CENTER,
    }),
    parrafo(
      esCuadernillo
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
  if (esCuadernillo) {
    hijos.push(
      parrafo('Estudiante: ______________________________________  Fecha: ______________', {
        size: 18,
      }),
      parrafo(''),
    )
  } else {
    hijos.push(
      parrafo(
        'Batería de 10 a 15 actividades por tema, alineadas a las dimensiones Ser · Saber · Hacer · Decidir. Selecciona, adapta o amplía las que apliques con tu grupo.',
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
      if (esCuadernillo) {
        t.items.forEach((it) => {
          hijos.push(parrafo(`${it.n}. ${it.enunciado}`, { size: 18 }))
          hijos.push(parrafo(LINEA_RESPUESTA, { color: '999999', size: 16 }))
          hijos.push(parrafo(LINEA_RESPUESTA, { color: '999999', size: 16 }))
          hijos.push(parrafo(''))
        })
      } else {
        hijos.push(tablaActividades(t.items))
        hijos.push(parrafo(''))
      }
    })
    hijos.push(parrafo(''))
  })

  const nombre = `${esCuadernillo ? 'Cuadernillo' : 'Actividades'}_${limpiarNombre(d.area || porArea[0]?.area)}_${limpiarNombre(d.grado)}_T${d.trimestre || ''}.docx`
  await descargarDocx(documentoA4(hijos), nombre)
}
