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
import { areasDePDC, DIMENSIONES, FORMATOS } from './evaluacion.js'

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

// Texto multilínea → varios párrafos dentro de una celda
const parrafosMulti = (texto, opts = {}) => {
  const lineas = String(texto || '').split('\n')
  if (lineas.length === 0) return [parrafo('', opts)]
  return lineas.map((l) => parrafo(l, opts))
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

function tablaDatosReferenciales(d) {
  const pares = [
    ['Distrito', d.distrito || ''],
    ['Unidad Educativa', d.unidad_educativa || ''],
  ]
  if (d.nivel !== 'Secundaria') pares.push(['Director/a', d.director || ''])
  pares.push(
    ['Maestra/o', d.maestro || ''],
    ['Área', d.area || ''],
    ['Grado y paralelo', d.grado || ''],
    ['Trimestre', d.trimestre ? `${d.trimestre}° Trimestre` : ''],
    ['Carga horaria', d.periodos_semana ? `${d.periodos_semana} períodos/semana` : ''],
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

  // Última fila: Período | Del ___ Al ___ (colspan 3)
  filas.push(
    new TableRow({
      children: [
        celdaEtiqueta('Período', 2000),
        celda({
          children: [
            parrafo(
              `Del: ${d.fecha_inicio || '___________'}   Al: ${d.fecha_fin || '___________'}`,
            ),
          ],
          width: 8466,
          colSpan: 3,
        }),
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

function tablaPrincipal(d) {
  const anchos = [1400, 1600, 3100, 1700, 600, 2066]
  const cursivaSemana = d.nivel === 'Secundaria'

  const encabezado = new TableRow({
    tableHeader: true,
    children: [
      celdaEncabezado('Objetivo de aprendizaje', anchos[0]),
      celdaEncabezado('Contenidos', anchos[1]),
      celdaEncabezado('Momentos del proceso formativo', anchos[2]),
      celdaEncabezado('Recursos', anchos[3]),
      celdaEncabezado('Períodos', anchos[4]),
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
          children: parrafosMulti(d.objetivoAprendizaje || ''),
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
          ...parrafosMulti(s.contenido, { italics: cursivaSemana }),
        ],
        width: anchos[1],
      }),
    )

    celdas.push(
      celda({ children: parrafosMulti(s.momentos, { italics: cursivaSemana }), width: anchos[2] }),
    )
    celdas.push(
      celda({ children: parrafosMulti(s.recursos, { italics: cursivaSemana }), width: anchos[3] }),
    )
    celdas.push(
      celda({
        children: [parrafo(String(s.periodos || ''), { align: AlignmentType.CENTER })],
        width: anchos[4],
        vAlign: VerticalAlign.CENTER,
      }),
    )

    // Criterios: datos solo en la fila de la Semana 1; filas 2-4 vacías
    celdas.push(
      celda({
        children: i === 0 ? parrafosMulti(textoCriterios(d.criterios)) : [parrafo('')],
        width: anchos[5],
      }),
    )

    filas.push(new TableRow({ children: celdas }))
  }

  // Última fila: nota de adaptaciones curriculares (colspan 6, gris claro)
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
export async function generarYDescargarDocx(datos) {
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
            semanas: d.semanas,
            criterios: d.criterios,
          },
        ]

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
    parrafo('Objetivo holístico de nivel', { bold: true }),
    parrafo(objetivoHolistico, { size: 18 }),
    parrafo(''),
  ]

  // Una tabla principal por área (con encabezado del nombre del área cuando hay >1)
  areasParaTabla.forEach((a, i) => {
    if (areasParaTabla.length > 1) {
      hijos.push(
        parrafo(`Área de saberes y conocimientos: ${a.area || `Área ${i + 1}`}`, {
          bold: true,
          size: 20,
        }),
      )
    }
    hijos.push(
      tablaPrincipal({
        ...d,
        objetivoAprendizaje: a.objetivoAprendizaje,
        semanas: a.semanas,
        criterios: a.criterios,
      }),
    )
    hijos.push(parrafo(''))
  })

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
  const url = URL.createObjectURL(blob)
  const a = document.createElement('a')
  a.href = url
  a.download = nombreArchivo(d)
  document.body.appendChild(a)
  a.click()
  document.body.removeChild(a)
  URL.revokeObjectURL(url)
}

// ─────────────────────────────────────────────────────────────────────────────
// INSTRUMENTO DE EVALUACIÓN derivado del PDC (rúbrica o lista de cotejo)
// ─────────────────────────────────────────────────────────────────────────────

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

  const limpiar = (s) =>
    String(s || '')
      .normalize('NFD')
      .replace(/[̀-ͯ]/g, '')
      .replace(/[^a-zA-Z0-9]+/g, '-')
      .replace(/^-+|-+$/g, '')
  const nombre = `Evaluacion_${limpiar(cfg.etiqueta)}_${limpiar(d.area || areas[0]?.area)}_${limpiar(d.grado)}_T${d.trimestre || ''}.docx`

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
