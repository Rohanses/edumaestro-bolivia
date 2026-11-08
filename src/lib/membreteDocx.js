import {
  AlignmentType,
  BorderStyle,
  Header,
  HorizontalPositionAlign,
  HorizontalPositionRelativeFrom,
  ImageRun,
  Paragraph,
  Table,
  TableCell,
  TableRow,
  TextRun,
  VerticalAlign,
  VerticalPositionAlign,
  VerticalPositionRelativeFrom,
  WidthType,
} from 'docx'
import {
  bytesDeDataUrl,
  ladosMembrete,
  lineasMembrete,
  llevaMarcaDeAgua,
  llevaMembrete,
  obtenerIdentidad,
} from './identidadInstitucional.js'

/**
 * El membrete institucional del Word: escudos y nombre del colegio en el
 * ENCABEZADO de la página, no en el cuerpo.
 *
 * POR QUÉ el encabezado: la tabla oficial del PDC (RM 0001/2026) no se toca, y
 * el encabezado de Word se repite solo en cada hoja, que es como lo llevan los
 * documentos de las unidades educativas. Además el maestro lo puede borrar en
 * Word con doble clic, sin descuadrar nada.
 */

const SIN_BORDE = { style: BorderStyle.NONE, size: 0, color: 'FFFFFF' }
const SIN_BORDES = {
  top: SIN_BORDE,
  bottom: SIN_BORDE,
  left: SIN_BORDE,
  right: SIN_BORDE,
  insideHorizontal: SIN_BORDE,
  insideVertical: SIN_BORDE,
}
const LADO_PX = 58 // ≈ 1,5 cm: se lee, y no le roba alto a la tabla

const hex = (c) =>
  String(c || '')
    .replace('#', '')
    .toUpperCase() || '1E3A8A'

function imagen(dataUrl) {
  const data = bytesDeDataUrl(dataUrl)
  if (!data) return null
  // Los escudos se guardan cuadrados (el editor encaja sin estirar), así que
  // ancho = alto nunca deforma.
  return new ImageRun({ type: 'png', data, transformation: { width: LADO_PX, height: LADO_PX } })
}

function celda(hijos, ancho, align = AlignmentType.CENTER) {
  return new TableCell({
    width: { size: ancho, type: WidthType.PERCENTAGE },
    borders: SIN_BORDES,
    verticalAlign: VerticalAlign.CENTER,
    children: hijos.length
      ? hijos.map((h) =>
          h instanceof Paragraph ? h : new Paragraph({ alignment: align, children: [h] }),
        )
      : [new Paragraph('')],
  })
}

function parrafosTexto(identidad, d, align) {
  const l = lineasMembrete(identidad, d)
  const conDatos = identidad.membrete?.conDatos !== false
  const p = []
  if (l.nombre)
    p.push(
      new Paragraph({
        alignment: align,
        children: [
          new TextRun({
            text: l.nombre,
            bold: true,
            size: 24,
            color: hex(identidad.color1),
            // Letra con serifa y espaciada: el membrete es lo formal de la hoja.
            font: 'Georgia',
            characterSpacing: 20,
          }),
        ],
      }),
    )
  if (conDatos && l.datos)
    p.push(
      new Paragraph({
        alignment: align,
        children: [new TextRun({ text: l.datos, size: 16, color: '444444', font: 'Georgia' })],
      }),
    )
  if (conDatos && l.lema)
    p.push(
      new Paragraph({
        alignment: align,
        children: [
          new TextRun({ text: l.lema, italics: true, size: 16, color: '444444', font: 'Georgia' }),
        ],
      }),
    )
  return p
}

/** La tabla invisible del membrete, o null si este documento no lleva. */
export function tablaMembrete(identidad, d = {}) {
  if (!llevaMembrete(identidad, { sinMembrete: d.sinMembrete })) return null
  const { izquierda, derecha, centro } = ladosMembrete(identidad)
  let fila
  if (centro.length) {
    const escudos = new Paragraph({
      alignment: AlignmentType.CENTER,
      children: centro
        .map(imagen)
        .filter(Boolean)
        .flatMap((img, i) => (i ? [new TextRun('   '), img] : [img])),
    })
    fila = [celda([escudos, ...parrafosTexto(identidad, d, AlignmentType.CENTER)], 100)]
  } else {
    // Con escudo a un solo lado, el texto se alinea hacia ese escudo.
    const align =
      izquierda && !derecha
        ? AlignmentType.LEFT
        : derecha && !izquierda
          ? AlignmentType.RIGHT
          : AlignmentType.CENTER
    fila = [
      celda([imagen(izquierda)].filter(Boolean), 12, AlignmentType.LEFT),
      celda(parrafosTexto(identidad, d, align), 76, align),
      celda([imagen(derecha)].filter(Boolean), 12, AlignmentType.RIGHT),
    ]
  }
  return new Table({
    width: { size: 100, type: WidthType.PERCENTAGE },
    borders: {
      ...SIN_BORDES,
      // La raya de abajo con los colores del colegio, como en el membrete impreso.
      bottom: { style: BorderStyle.DOUBLE, size: 6, color: hex(identidad.color1) },
    },
    rows: [new TableRow({ children: fila })],
  })
}

// ≈ 11,7 cm: ocupa el centro de la hoja sin llegar a los bordes, en carta y en oficio.
const LADO_MARCA_PX = 440

/**
 * La marca de agua: el escudo aclarado, flotando DETRÁS del texto y centrado en
 * la PÁGINA (no en el margen). Va dentro del encabezado para que Word la repita
 * en todas las hojas, y el maestro la puede borrar con doble clic en el
 * encabezado, como cualquier marca de agua de Word.
 */
export function parrafoMarcaDeAgua(identidad, d = {}) {
  if (!llevaMarcaDeAgua(identidad, { sinMembrete: d.sinMembrete })) return null
  const data = bytesDeDataUrl(identidad.imagenes.marca)
  if (!data) return null
  return new Paragraph({
    children: [
      new ImageRun({
        type: 'png',
        data,
        transformation: { width: LADO_MARCA_PX, height: LADO_MARCA_PX },
        floating: {
          horizontalPosition: {
            relative: HorizontalPositionRelativeFrom.PAGE,
            align: HorizontalPositionAlign.CENTER,
          },
          verticalPosition: {
            relative: VerticalPositionRelativeFrom.PAGE,
            align: VerticalPositionAlign.CENTER,
          },
          behindDocument: true,
          allowOverlap: true,
        },
      }),
    ],
  })
}

/**
 * Lo que cada generador agrega a su sección: `{ headers }` con el membrete, o
 * nada. Nunca lanza: sin identidad, el documento sale como siempre.
 */
export async function encabezadoInstitucional(d = {}) {
  try {
    if (d.sinMembrete) return {}
    const identidad = d.identidad ?? (await obtenerIdentidad())
    const tabla = tablaMembrete(identidad, d)
    const marca = parrafoMarcaDeAgua(identidad, d)
    if (!tabla && !marca) return {}
    const hijos = tabla ? [tabla, new Paragraph({ children: [], spacing: { after: 60 } })] : []
    if (marca) hijos.push(marca)
    return { headers: { default: new Header({ children: hijos }) } }
  } catch {
    return {}
  }
}
